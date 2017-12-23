From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Warn about the classpath hook and required jdk buildInput
Date: Sat, 23 Dec 2017 23:03:36 +0000
Message-ID: <32451.c353753148@nixpkgs.nixlore.dev>
In-Reply-To: <32451@nixpkgs.nixlore.dev>
References: <32451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32451#issuecomment-353753148
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems redundant. If you search for CLASSPATH in Nixpkgs manual, the first phrase is: "The OpenJDK has a stdenv setup hook that adds any JARs in the `share/java` directories of the build inputs to the `CLASSPATH` environment variable." Maybe it should be rephrased, but does it have to be repeated in a warning box?
