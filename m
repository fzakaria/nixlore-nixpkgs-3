From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Clojure's_maven_cache_.m2_folder_is_under_$HOME/=E2=80=99?= =?utf-8?q?=3F=E2=80=99_folder?=
Date: Thu, 05 Dec 2019 13:53:46 +0000
Message-ID: <75011.c562137893@nixpkgs.nixlore.dev>
In-Reply-To: <75011@nixpkgs.nixlore.dev>
References: <75011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75011#issuecomment-562137893
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it normal to have .m2 under $HOME/’?’ ?

yes, maven uses by default `${user.home}/.m2/repository` to store the local repository. See: https://maven.apache.org/settings.html
