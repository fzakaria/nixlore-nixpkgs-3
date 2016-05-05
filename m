From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: keep source files for IDE support
Date: Thu, 05 May 2016 19:05:00 +0000
Message-ID: <15155.c217245339@nixpkgs.nixlore.dev>
In-Reply-To: <15155@nixpkgs.nixlore.dev>
References: <15155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15155#issuecomment-217245339
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm based on the discussion at https://github.com/NixOS/nixpkgs/pull/13661, my understanding is that `JAVA_HOME` is typically set explicitly, and is not picked up from the user's profile.
