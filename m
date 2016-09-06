From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5Full broken on master and release-16.09
Date: Tue, 06 Sep 2016 20:44:35 +0000
Message-ID: <18367.c245085027@nixpkgs.nixlore.dev>
In-Reply-To: <18367@nixpkgs.nixlore.dev>
References: <18367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18367#issuecomment-245085027
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

D'oh, it indeed does have a reverse dependency in the repo (`multimc`) which does build now.  Pushed to master & release-16.09.
