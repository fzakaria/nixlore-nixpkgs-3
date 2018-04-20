From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli-visualizer: 1.6 -> 1.7
Date: Fri, 20 Apr 2018 14:44:36 +0000
Message-ID: <39256.c383119331@nixpkgs.nixlore.dev>
In-Reply-To: <39256@nixpkgs.nixlore.dev>
References: <39256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39256#issuecomment-383119331
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW `vis` (name of binary for cli-visualizer) is currently broken AFAICT-- aborts on launch and gdb shows something about std::locale, maybe related to #38991 since it works on 18.03.

Hard to do sanity check of functionality when it fails to start! :)

-----

Hmm, but it does it not abort for you/your tool? cc @ryantm
