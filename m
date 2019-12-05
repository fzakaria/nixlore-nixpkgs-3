From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitolite: wrap gitolite-shell
Date: Thu, 05 Dec 2019 13:53:36 +0000
Message-ID: <75005.r327563228@nixpkgs.nixlore.dev>
In-Reply-To: <75005@nixpkgs.nixlore.dev>
References: <75005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75005#pullrequestreview-327563228
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could be out of date on the current best practice: 

git can go in propagatedBuildInputs and makeWrapper can go in nativeBuildInputs
