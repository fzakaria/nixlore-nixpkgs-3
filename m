From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Precision strike
Date: Fri, 10 Mar 2017 15:12:58 +0000
Message-ID: <23560.c285693713@nixpkgs.nixlore.dev>
In-Reply-To: <23560@nixpkgs.nixlore.dev>
References: <23560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23560#issuecomment-285693713
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This LGTM. An idea for the future: what if there was a `stdenv` attribute called `removeReferencesTo` and a standard setup hook that'd process all outputs and strip out those references automatically, obviating the need to pass `removeReferencesTo` explicitly & add that boiler plate to `postFixup`?
