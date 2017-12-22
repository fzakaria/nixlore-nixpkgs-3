From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_skype_=E2=80=94_wrong_.deb_or_sha256?=
Date: Fri, 22 Dec 2017 19:35:48 +0000
Message-ID: <32977.c353662300@nixpkgs.nixlore.dev>
In-Reply-To: <32977@nixpkgs.nixlore.dev>
References: <32977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32977#issuecomment-353662300
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe it'd be better to just backport the new version (8.11.0.4)? Note that the update spans two commits: 
* f7ac0760a14999837462e7338ef81e5632c93b2f
* 4ce310f95dc74c4209987bcfee127b31bb798fba
* (and 9045920bfaff301557a1a47046001971c374f2b2 adds comment)
