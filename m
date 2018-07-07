From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluent: init at 4.1.1-2.11
Date: Sat, 07 Jul 2018 09:47:07 +0000
Message-ID: <43137.c403203601@nixpkgs.nixlore.dev>
In-Reply-To: <43137@nixpkgs.nixlore.dev>
References: <43137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43137#issuecomment-403203601
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also similar to how homebrew packages confluent(https://github.com/sgerrand/homebrew-confluent-platform/blob/master/Formula/confluent-oss.rb). I know this could be somehow built from source, but compiled java files are i think fine for now, also based on the fact that we are also not building kafka from source.
