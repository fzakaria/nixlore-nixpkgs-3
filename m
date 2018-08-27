From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s is from bootstrap tools??
Date: Mon, 27 Aug 2018 13:35:31 +0000
Message-ID: <36947.c416228613@nixpkgs.nixlore.dev>
In-Reply-To: <36947@nixpkgs.nixlore.dev>
References: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-416228613
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I have the branch at https://github.com/dezgeg/nixpkgs/tree/update-bootstrap. IT seemed to work for me, as in fixing the i686 packages that used to be broken. Just need someone to upload them to an official location, for which the commit message has a script for whoever is responsible for that.

(edit: https://github.com/dezgeg/nixpkgs/tree/update-bootstrap-rebased rebased to today's staging to fix a conflict, not tested)
