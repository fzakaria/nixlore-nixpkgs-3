From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setup hook of gobject-introspection in nativeBuildInputs does not run with strictDeps
Date: Thu, 07 Mar 2019 16:41:05 +0000
Message-ID: <56943.c470600145@nixpkgs.nixlore.dev>
In-Reply-To: <56943@nixpkgs.nixlore.dev>
References: <56943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-470600145
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gobject-introspection is a terrible thing that makes cross compilation impossible. Try adding it as both as a `buildInput` and `nativeBuildInput` to get native builds working.

CC @Eternaleye
