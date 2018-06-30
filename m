From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need help packaging ppxlib
Date: Sat, 30 Jun 2018 08:07:02 +0000
Message-ID: <42738.c401525707@nixpkgs.nixlore.dev>
In-Reply-To: <42738@nixpkgs.nixlore.dev>
References: <42738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42738#issuecomment-401525707
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash in the `src` attribute is wrong: you build a different library (`ppx_tools_versioned`).

To build `ppxlib`, it seems that updating the JaneStreet libraries first to version 0.11.0 is required.
