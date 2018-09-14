From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Fri, 14 Sep 2018 22:00:56 +0000
Message-ID: <46667.c421495674@nixpkgs.nixlore.dev>
In-Reply-To: <46667@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#issuecomment-421495674
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa the changes have been made. The reason why I am responding to the conversations on the code review in a single comment. Is that when I rebase with git (to keep it to only a few commits). Github completely looses track of where you made the comment. Is there a way around this?

> What is the purpose of `components`?

Components in hoomd-blue are a set of features to include with the installation. The components are included within the git repository. Here is the documenation for one of the componenets https://hoomd-blue.readthedocs.io/en/stable/package-hpmc.html.
