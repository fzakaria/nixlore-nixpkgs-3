From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Directories created from fetchFromGitHub are not writable
Date: Tue, 29 Mar 2016 02:15:51 +0000
Message-ID: <14277.c202669212@nixpkgs.nixlore.dev>
In-Reply-To: <14277@nixpkgs.nixlore.dev>
References: <14277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14277#issuecomment-202669212
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nix store is immutable: outputs, once created, must never change. What you are proposing would violate a fundamental feature of Nix.
