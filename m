From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/xserver: Changed xrandrHeads to support corresponding monitor section configuration in Xorg
Date: Fri, 21 Apr 2017 07:47:16 +0000
Message-ID: <15353.c296113069@nixpkgs.nixlore.dev>
In-Reply-To: <15353@nixpkgs.nixlore.dev>
References: <15353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15353#issuecomment-296113069
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Also how do you write code markup inside the change log XML?

Example:
```
<programlisting><![CDATA[
{
  imports = [ <nixpkgs/nixos/modules/services/misc/gitit.nix> ];
}
]]></programlisting>
```
