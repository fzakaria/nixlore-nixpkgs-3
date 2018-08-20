From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfig: 3.2.5b -> 3.2.7a
Date: Mon, 20 Aug 2018 21:25:57 +0000
Message-ID: <45354.c414468642@nixpkgs.nixlore.dev>
In-Reply-To: <45354@nixpkgs.nixlore.dev>
References: <45354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45354#issuecomment-414468642
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa Neither of these packages are specifically [blacklisted](https://github.com/ryantm/nixpkgs-update/blob/master/src/Blacklist.hs). My auto updater has been trying to update xfig. Here is the [relevant error message](https://gist.github.com/ryantm/ac41cddb2857da6f55abab6ae5037e4c#file-20180817_ups-log-L194-L195) from the last run

Looks like our inclusion of fig2dev hasn't been [picked up by Repology](https://repology.org/metapackage/fig2dev/versions) yet when it is, my bot will try to update it.
