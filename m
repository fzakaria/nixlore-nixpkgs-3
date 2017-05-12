From: "blogle" <blogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: redo setuptools bootstrapping
Date: Fri, 12 May 2017 18:58:06 +0000
Message-ID: <22210.c301158603@nixpkgs.nixlore.dev>
In-Reply-To: <22210@nixpkgs.nixlore.dev>
References: <22210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22210#issuecomment-301158603
X-GitHub-Login: blogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the packages I am attempting to install has a dependency on `setuptools` >30, and ultimately I stumbled across this issue. what needs to be done to get this merged? And is there anything I can do as a stop gap to get `setuptools` 35 installed in the interim. I tried authoring a custom expression, but It seems to me that the `pip` tries to cleanup the previous version `30.2.0` which obviously fails as it cant modify the store.
