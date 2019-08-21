From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha28
Date: Wed, 21 Aug 2019 17:47:27 +0000
Message-ID: <67076.c523574107@nixpkgs.nixlore.dev>
In-Reply-To: <67076@nixpkgs.nixlore.dev>
References: <67076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67076#issuecomment-523574107
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexarice it's an issue with the latest versions of libpng being more strict. https://stackoverflow.com/questions/22745076/libpng-warning-iccp-known-incorrect-srgb-profile

Shouldn't cause any crashes, just a warning.
