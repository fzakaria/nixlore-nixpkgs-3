From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Sun, 06 Apr 2025 10:30:26 +0000
Message-ID: <67576.c2781352781@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2781352781
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's my system image, so it does not have gimp 3 currently (i guess i should include it to make it easier for tou to test 😅)

I made a branch that will provide `gimp3` out of the box:
```
nix run github:Sigmanificient/dotfiles/gimp3#nixosConfigurations.Sigmachine.config.system.build.vm
```
![image](https://github.com/user-attachments/assets/a9e5918a-0046-49d7-ba1f-fc7799aac3a5)
