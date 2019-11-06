From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: 0.19.8.1 -> 0.20.1
Date: Wed, 06 Nov 2019 23:36:13 +0000
Message-ID: <72946.c550550347@nixpkgs.nixlore.dev>
In-Reply-To: <72946@nixpkgs.nixlore.dev>
References: <72946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72946#issuecomment-550550347
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, upstream actually [recommends](https://git.savannah.gnu.org/gitweb/?p=gettext.git;a=blob;f=PACKAGING;h=f4bae4561ec70a9de2532502b5c2358bb976036c;hb=55b8fe9a2f12b22eb3ee6baf973e03e60b3a9915) packaging gettext-runtime, libtextstyle (newly introduced) and gettext-tools separately. And they seem to have the projects properly divided each in its own directory.
