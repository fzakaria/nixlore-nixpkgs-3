From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] metasploit: 4.16.1 -> 5.0.1
Date: Wed, 27 Feb 2019 09:07:21 +0000
Message-ID: <54405.c467782271@nixpkgs.nixlore.dev>
In-Reply-To: <54405@nixpkgs.nixlore.dev>
References: <54405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54405#issuecomment-467782271
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `metasploit-framework` is fetched from git. So if the revision you build changes, this will change as well. Right now you use the `refs/tags/5.0.1`, but it might be better to use a fixed revision instead of a tag.
