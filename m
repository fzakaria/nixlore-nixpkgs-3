From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] openjdk : add version 6
Date: Wed, 04 Jan 2017 15:36:42 +0000
Message-ID: <21641.c270400485@nixpkgs.nixlore.dev>
In-Reply-To: <21641@nixpkgs.nixlore.dev>
References: <21641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21641#issuecomment-270400485
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kotlin should work just fine with JDK 8, you may just have to define your target JVM to be 1.6 in your build tool if you target a JRE 6 environment.
