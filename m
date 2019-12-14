From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] cyrus_imapd: init at 3.0.11
Date: Sat, 14 Dec 2019 20:00:23 +0000
Message-ID: <64616.c565748411@nixpkgs.nixlore.dev>
In-Reply-To: <64616@nixpkgs.nixlore.dev>
References: <64616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64616#issuecomment-565748411
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if perl should be in nativeBuildInputs or in buildInputs. The perl interpreter is used during the build, but it is also needed at run-time.
