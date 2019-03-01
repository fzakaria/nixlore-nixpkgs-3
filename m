From: "acyuta108" <acyuta108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Proposal to changes in contribution guidelines for custom nixpkgs
Date: Fri, 01 Mar 2019 22:57:30 +0000
Message-ID: <56545.c468840008@nixpkgs.nixlore.dev>
In-Reply-To: <56545@nixpkgs.nixlore.dev>
References: <56545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56545#issuecomment-468840008
X-GitHub-Login: acyuta108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what is so wrong with a README file. Every repo in GH has one. It's searchable (in page and search engine), supports versioning, it has nice formatting and it can be collocated to the actual package, and: it's free and immediately available since there is no extra coding to make it work in search result (unlike meta.foo).
The only downside I see is for devs cloning and updating the repo will have extra data to download and store.

From what I can tell, the only 2 official ways to search Nixpkgs are the cli and https://nixos.org/nixos/packages.html. If we can modify the web client, then sure, adding a `meta.configuration` might be useful.

Having said that, I don't think it will improve the UX when you search, since it's going to add extra data to the response, which btw is already somewhat slow (no caching?). 

Better to offload the storage and availabilty to GH, don't you think?
