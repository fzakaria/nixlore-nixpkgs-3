From: "zachcoyle" <zachcoyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: init vim-prettier
Date: Tue, 05 Feb 2019 05:54:39 +0000
Message-ID: <55242.c460522238@nixpkgs.nixlore.dev>
In-Reply-To: <55242@nixpkgs.nixlore.dev>
References: <55242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55242#issuecomment-460522238
X-GitHub-Login: zachcoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `prettier` devs' recommendation is to use a version that is installed as part of a project's npm dependencies, as the formatting is not necessarily consistent between versions. That being said, I think that pulling it in here would be ideal as a fallback, but I'm not sure how to get `prettier` into the path from here.
