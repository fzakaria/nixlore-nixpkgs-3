From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild causes sudo to be required to adjust screen brightness
Date: Fri, 05 Apr 2019 11:52:05 +0000
Message-ID: <14168.c480247808@nixpkgs.nixlore.dev>
In-Reply-To: <14168@nixpkgs.nixlore.dev>
References: <14168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-480247808
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HI ! For the brightness control - setting `hardware.brightnessctl.enable` to true and adding my user to the `video` group helped - no admin prompt anymore.

Is this issue more broad than being about controlling the brightness now ? If so - would it help to change the title/description ? If not - is there anything else that we need to do to close it ? Thanks so much ! :)
