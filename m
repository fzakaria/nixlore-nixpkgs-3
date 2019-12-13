From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Fri, 13 Dec 2019 14:59:44 +0000
Message-ID: <75247.c565472080@nixpkgs.nixlore.dev>
In-Reply-To: <75247@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#issuecomment-565472080
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you again @primeos for your time and review, I've made the fixes you asked, important changes made in this iteration :

 - We now have a `wrapperFeatures` that can be used like you proposed (it's way cleaner).
 - I've moved `swaybg` to the wrapper.

EDIT: I'm still having trouble to understand the exact behavior of `wrapGAppsHook`, it seems what in `buildInputs` can affect how it behaves, but I'm not sure why.
