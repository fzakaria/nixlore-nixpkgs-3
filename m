From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clonehero: init at 0.23.2.2
Date: Wed, 28 Aug 2019 20:46:38 +0000
Message-ID: <67643.c525915814@nixpkgs.nixlore.dev>
In-Reply-To: <67643@nixpkgs.nixlore.dev>
References: <67643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67643#issuecomment-525915814
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 Does the game not launch at all?

I have the following sound configuration in my ``configuration.nix``:
```nix
{
  sound.enable = true;
  hardware.pulseaudio.enable = true;
}
```
