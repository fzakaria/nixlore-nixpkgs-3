From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nomad: "Nomad UI is not available in this binary."
Date: Tue, 02 Jun 2020 15:18:21 +0000
Message-ID: <64410.c637609956@nixpkgs.nixlore.dev>
In-Reply-To: <64410@nixpkgs.nixlore.dev>
References: <64410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64410#issuecomment-637609956
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant.

How I suggest to solve this ticket:

include a `nomad-bin` package just like we have `vault-bin`; that does ship the UI but isn't built from source
