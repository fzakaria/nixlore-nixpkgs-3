From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensc: 0.15.0 -> 0.17.0
Date: Wed, 15 Nov 2017 15:17:29 +0000
Message-ID: <31428.r76816911@nixpkgs.nixlore.dev>
In-Reply-To: <31428@nixpkgs.nixlore.dev>
References: <31428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31428#pullrequestreview-76816911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
  /nix/store/8ha8h01s0k11xmpfpzghxywh2ir9rsjr-source.drv
  /nix/store/y1nislnfvbcd7m1dd83pwm8wma92gc5s-opensc-0.17.0.drv
these paths will be fetched (0.05 MiB download, 0.37 MiB unpacked):
  /nix/store/sww2q5wyw5ng1pjmbf01xdzlffinbxmj-docbook-xml-4.1.2
fetching path ‘/nix/store/sww2q5wyw5ng1pjmbf01xdzlffinbxmj-docbook-xml-4.1.2’...
unable to connect to ‘mac1’
unable to open SSH connection to ‘mac1’, trying other available machines...
building path(s) ‘/nix/store/9ppq6rd4zpsp5l7prm4f5rq05573zbia-source’
killing process 18715
error: a ‘x86_64-darwin’ is required to build ‘/nix/store/8ha8h01s0k11xmpfpzghxywh2ir9rsjr-source.drv’, but I am a ‘x86_64-linux’
```
