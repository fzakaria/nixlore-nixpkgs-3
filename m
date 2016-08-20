From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dejadup init:34.2.
Date: Sat, 20 Aug 2016 12:50:07 +0000
Message-ID: <17844.c241198440@nixpkgs.nixlore.dev>
In-Reply-To: <17844@nixpkgs.nixlore.dev>
References: <17844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17844#issuecomment-241198440
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> meant it other way around

Disregard. Vala packages some bindings for some libraries, but it's no longer\never was the case for libsecret so there's no issues there.

~~What I'm saying is that it's going to be a circular dependency. Vala and libsecret will each need an unwrapped version, and then compile against each-other. Simply adding vala to libsecret will work now. But in a couple of month when libsecret stabilizes, it's going to be messy.~~
