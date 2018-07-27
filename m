From: "jacobjwebber" <jacobjwebber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Release Notes for 18.03 do not tell how to upgrade
Date: Fri, 27 Jul 2018 13:42:41 +0000
Message-ID: <40351.c408422196@nixpkgs.nixlore.dev>
In-Reply-To: <40351@nixpkgs.nixlore.dev>
References: <40351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40351#issuecomment-408422196
X-GitHub-Login: jacobjwebber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello I am a beginner user of NixOS.
First of all thank you for all the work you are doing on this. I did find it annoying not to find the instructions on how to upgrade not included in the release notes - I found the instructions via googling, coming here and seeing the link in @vcunat 's comment. Also (not sure if this is the correct place to raise it) the upgrade instructions did not work for me. The 
```
# nixos-rebuild switch --upgrade
```
command required sudo privileges. However, if you add the 18.03 channel as a normal user then it wont upgrade the channel for the super user.

There is the following note
> Note: Channels are set per user. This means that running nix-channel --add as a non root user (or without sudo) will not affect configuration in /etc/nixos/configuration.nix

but it still doesn't make the commands correct (or, in my opinion, make what is going on particularly clear). Perhaps the manual should tell you to switch to super user before running the channel commands?

It would have made my upgrade faster in smoother to have precise upgrade commands in the release notes (with priveleges required).

Apologies if I am doing it all wrong - I appreciate this is not a support forum. But there does seem to be a bug in the documentation and I thought a beginners perspective might be useful.
