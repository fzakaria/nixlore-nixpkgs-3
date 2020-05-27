From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa fails to (cross-)compile
Date: Wed, 27 May 2020 17:52:54 +0000
Message-ID: <88961.c634834275@nixpkgs.nixlore.dev>
In-Reply-To: <88961@nixpkgs.nixlore.dev>
References: <88961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88961#issuecomment-634834275
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dcbaker so it looks like the cross CI extends the native build to get access to native wayland-scanner? We did something similar in https://github.com/NixOS/nixpkgs/pull/89036 --- just making sure it isn't intended that one might build `wayland-scanner` as a separate package from the rest of wayland.
