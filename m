From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sun, 15 Jan 2017 15:25:41 +0000
Message-ID: <21268.c272702038@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#issuecomment-272702038
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy I generally like that interface--I think I brought it up before on IRC. The only issue I see is if we do get "smart" splicing based on the normal roll of derivations, there's no obvious syntax for using the default in most cases *in a specific package*, and forcing native/cross in others. Either one uses `callPackage` or "`doubleCallPackage`"---do we need a 3 argument variant for the splicing and manual?!
