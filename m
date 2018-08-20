From: "imuli" <imuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: set broadcast address
Date: Mon, 20 Aug 2018 17:09:08 +0000
Message-ID: <45003.c414391735@nixpkgs.nixlore.dev>
In-Reply-To: <45003@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003#issuecomment-414391735
X-GitHub-Login: imuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I have a partial version (still with a bug in the networkd version - not clear on how to add fields to that generated file) that drops the "-" option and just gives empty (corresponding to "+") and a full IP address as options to better match up with networkd.
