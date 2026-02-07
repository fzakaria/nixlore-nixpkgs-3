From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Sat, 07 Feb 2026 10:17:18 +0000
Message-ID: <487497.c3864099492@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-3864099492
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260207101718.JJeSvDWK_6ekaTGwhfcRqbqvUOYP57qB-lcD4vOY3lM@z>

I feel like the question needs to be asked: i can't think of a single scenario in NixOS where you have a luks encrypted disk that is encrypted with a systemd plugin but you don't have systemd-cryptsetup available.  

Can't people just type `systemd-cryptsetup attach` instead?

Is this just about UX?
