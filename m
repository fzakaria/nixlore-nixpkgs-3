From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Newstyle setup vars
Date: Thu, 26 Oct 2017 16:33:56 +0000
Message-ID: <28448.c339724314@nixpkgs.nixlore.dev>
In-Reply-To: <28448@nixpkgs.nixlore.dev>
References: <28448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28448#issuecomment-339724314
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari says defining the `_FOR_BUILD` variants is in fact needed. So either we should merge this, or get rid of the old-style vars too.
