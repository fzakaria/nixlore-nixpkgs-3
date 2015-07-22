From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreclr: disable i686 build
Date: Wed, 22 Jul 2015 08:02:25 +0000
Message-ID: <8939.c123608049@nixpkgs.nixlore.dev>
In-Reply-To: <8939@nixpkgs.nixlore.dev>
References: <8939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8939#issuecomment-123608049
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Jul 22, 2015, at 09:49 AM, lethalman wrote:

> This is not the right way. Set `platforms = [ "x86_64-linux" ];`.

Ah, okay. Done.
