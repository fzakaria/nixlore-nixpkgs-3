From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openshot-qt usage of animated title and title isn't possible
Date: Tue, 03 Sep 2019 13:30:52 +0000
Message-ID: <48591.c527459367@nixpkgs.nixlore.dev>
In-Reply-To: <48591@nixpkgs.nixlore.dev>
References: <48591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48591#issuecomment-527459367
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue. OpenShot is pretty much unusable as-is. :-(

I believe that upstream should not rely on those files having `+w` permissions when they copy them, i.e. they should make sure their locally created copy gets write permissions after it's been created.

EDIT: https://github.com/OpenShot/openshot-qt/issues/2972
