From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zeek: fix zeekctl and add Zeek module to deploy it
Date: Fri, 01 May 2020 05:36:12 +0000
Message-ID: <86435.c622257171@nixpkgs.nixlore.dev>
In-Reply-To: <86435@nixpkgs.nixlore.dev>
References: <86435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86435#issuecomment-622257171
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not merge the comment of the Zeek plugin.  we should have a discussion to clarify which approach is good to install a plugin. such as set bool for each plugin or zeek.(plugin.name) to install it.
