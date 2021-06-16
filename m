From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-fast-syntax-highlighting:init at 1.54
Date: Wed, 16 Jun 2021 08:20:34 +0000
Message-ID: <65429.c862157301@nixpkgs.nixlore.dev>
In-Reply-To: <65429@nixpkgs.nixlore.dev>
References: <65429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65429#issuecomment-862157301
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl sorry to bother you in this old issue but how did you use the package? Did you just do 
```nix
{
  programs.zsh.interactiveShellInit = ''
    source ${pkgs.zsh-fast-syntax-highlighting}/share/zsh/site-functions/fast-syntax-highlighting.plugin.zsh
  '';
}
```
in your configuration.nix or is there a better way?
