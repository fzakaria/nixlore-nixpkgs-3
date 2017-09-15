From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble rendering fonts in IntelliJ when using OpenJDK from nixpkgs
Date: Fri, 15 Sep 2017 12:40:43 +0000
Message-ID: <29151.c329771450@nixpkgs.nixlore.dev>
In-Reply-To: <29151@nixpkgs.nixlore.dev>
References: <29151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29151#issuecomment-329771450
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure - but I'm sure I've used various flavors of the OpenJDK (including Zulu but also just standard Ubuntu builds) previously with the -noJDK version of IntelliJ without this issue. At least the linked issue above proposes some nix-oriented workarounds as well. 

Getting a bit off topic, but I sort of like the idea of not depending on hardcoded version values for IntelliJ anyway - though they can be updated, the 'update.pl' script is not run regularly or in an automated fashion as might be desired by a CI/CD system, so one is at the mercy of both JetBrains not keeping old versions up, and of nixpkgs not necessarily keeping up with the latest versions. Is there any sort of CI system for nixpkgs that could automatically run update.pl and generate a PR using the github `hub` command?
