From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tcl/tk: update to 8.5.15, fix #1479
Date: Fri, 21 Mar 2014 06:19:56 +0000
Message-ID: <1515.c38251722@nixpkgs.nixlore.dev>
In-Reply-To: <1515@nixpkgs.nixlore.dev>
References: <1515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1515#issuecomment-38251722
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah they all have a "derivation was garbage collected prior to build" error, but reevaluating won't help as it will just be cached. @edolstra @rbvermaa Can you help here?
