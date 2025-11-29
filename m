From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a react-native Android project fails (gradle)
Date: Sat, 29 Nov 2025 06:39:44 +0000
Message-ID: <72220.c3591048487@nixpkgs.nixlore.dev>
In-Reply-To: <72220@nixpkgs.nixlore.dev>
References: <72220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72220#issuecomment-3591048487
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#449037 switches us to the upstream Gradle wrapper which takes GRADLE_OPTS (and is very nearly the same one React native and Android use in general), so this should soon be solved in unstable.
