From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnash: init at 0.8.11-2017-03-08 [WIP]
Date: Mon, 19 Jun 2017 02:48:10 +0000
Message-ID: <26620.c309326178@nixpkgs.nixlore.dev>
In-Reply-To: <26620@nixpkgs.nixlore.dev>
References: <26620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26620#issuecomment-309326178
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the plugin requires a header file `npupp.h` which is missing from the [npapi_sdk](https://github.com/mozilla/npapi-sdk/tree/master/headers) package. It's probably a lost cause.
