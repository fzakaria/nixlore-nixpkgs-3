From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ptvsd: init at 4.3.2
Date: Mon, 18 May 2020 00:45:07 +0000
Message-ID: <88005.c629889577@nixpkgs.nixlore.dev>
In-Reply-To: <88005@nixpkgs.nixlore.dev>
References: <88005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88005#issuecomment-629889577
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ptrhlm done, sorry

On Sun, May 17, 2020 at 4:42 PM ptrhlm <notifications@github.com> wrote:

> *@ptrhlm* commented on this pull request.
> ------------------------------
>
> In pkgs/development/python-modules/ptvsd/default.nix
> <https://github.com/NixOS/nixpkgs/pull/88005#discussion_r426318397>:
>
> > +  version = "4.3.2";
> +
> +  format = "wheel";
> +
> +  src = fetchPypi {
> +    inherit pname version format;
> +    sha256 = "459137736068bb02515040b2ed2738169cb30d69a38e0fd5dffcba255f41e68d";
> +  };
> +
> +  checkInputs = [ pytest ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/Microsoft/ptvsd/";
> +    description = "An implementation of the Debug Adapter Protocol for Python";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ leungbk ];
>
> Please add yourself to maintainers list:
> https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/88005#pullrequestreview-413211079>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AG65GOX4JI3GIRXPN7OIHO3RSBY7NANCNFSM4NDF5BVQ>
> .
>
