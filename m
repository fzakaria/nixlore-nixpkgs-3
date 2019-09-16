From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: reduce log output
Date: Mon, 16 Sep 2019 00:55:40 +0000
Message-ID: <68869.c531615506@nixpkgs.nixlore.dev>
In-Reply-To: <68869@nixpkgs.nixlore.dev>
References: <68869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68869#issuecomment-531615506
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, ran through. Total log size for `qt511.qtwebengine` is ~6MB. There are still some warnings left, but with way lower, more acceptable frequency, like `-Wpacked-not-aligned` (3.6k occurrences). I think this is sufficient as is. :+1:
