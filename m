From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Mon, 03 May 2021 14:38:29 +0000
Message-ID: <85039.c831303109@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-831303109
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for trying it out
kinda sounds like, if you need `extraModules = [ "i7core_edac" ];`, it won't work
the option may still have value because of the example pointing to investigate the `i7core_edac` module

unfortunately i have no idea how to investigate that issue
