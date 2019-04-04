From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Thu, 04 Apr 2019 19:36:09 +0000
Message-ID: <43017.c480034253@nixpkgs.nixlore.dev>
In-Reply-To: <43017@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#issuecomment-480034253
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I, personally, am very interested and Serokell, in principle, too, however I’ll need to check whether we can actually devote any effort to this at the moment.
My current view on the subject is rather pessimistic: I feel that it is easier to rewrite all of nixpkgs Haskell infrastructure form scratch, migrating it to cabal-new and resolving other issues at the same time. However, I’ll take a look at the issue you mentioned and see if we can fix boot libraries in a less intrusive way...
