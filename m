From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubeless: init at 1.0.4
Date: Thu, 22 Aug 2019 07:58:06 +0000
Message-ID: <66720.rc316542644@nixpkgs.nixlore.dev>
In-Reply-To: <66720.patch.0ce6eb4b5911@nixpkgs.nixlore.dev>
References: <66720@nixpkgs.nixlore.dev> <66720.patch.0ce6eb4b5911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66720#discussion_r316542644
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -38,6 +38,11 @@
>    See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
>    */
>  {
> +  "00-matt" = {

Meanwhile, there was an update to the format of this file, specifically we've added `githubId` -- could you reread the instructions from a master version of the file and update accordingly?
