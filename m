From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geary fails to build on master
Date: Sun, 13 Jan 2019 08:15:36 +0000
Message-ID: <53864.c453810689@nixpkgs.nixlore.dev>
In-Reply-To: <53864@nixpkgs.nixlore.dev>
References: <53864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53864#issuecomment-453810689
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely the following change from Vala 0.42.4:

>  + Type check for errors require an error expression [[#362](https://gitlab.gnome.org/GNOME/vala/issues/362)]
