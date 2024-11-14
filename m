From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a react-native Android project fails (gradle)
Date: Thu, 14 Nov 2024 16:16:07 +0000
Message-ID: <72220.c2476839366@nixpkgs.nixlore.dev>
In-Reply-To: <72220@nixpkgs.nixlore.dev>
References: <72220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72220#issuecomment-2476839366
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomodachi94 the Gradle helpers changed nothing about this issue. This issue is about the Gradle script running a prebuilt aapt2 which fails to run with Nix. The solution presented in this thread is to override the path to the aapt2 binary.
