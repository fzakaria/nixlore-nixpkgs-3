From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [needs help] mindustry-bin: init at 5.0 v99
Date: Tue, 29 Oct 2019 23:31:11 +0000
Message-ID: <72198.c547674537@nixpkgs.nixlore.dev>
In-Reply-To: <72198@nixpkgs.nixlore.dev>
References: <72198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72198#issuecomment-547674537
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The jar includes some libraries in binary form, so this requires an extra step to extract the libs from the jar, path them and repack the jar.
Building from source is complicated due to the use of the gradle warpper.
