From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk : init at 2.0.3
Date: Wed, 25 Oct 2017 04:38:09 +0000
Message-ID: <30750.c339212129@nixpkgs.nixlore.dev>
In-Reply-To: <30750@nixpkgs.nixlore.dev>
References: <30750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30750#issuecomment-339212129
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin, I have tried it in the first place, but it has a big number of nuget dependences which will only make it more difficult for creating sandboxed package. On the other hand, there is a pre built version of sdk also for Windows and Mac OS, so it should be possible to pull it to and patch (probably differently for Darwin).

Even though it is doable to build sources, I simply thought that it is not practical to spend so much time on it now.

Can you please name benefits for doing it, granted that we will end up downloading many more pre built packages for that? If not download then build with mono, which is not in the perfect condition either in NixOS at the moment.
