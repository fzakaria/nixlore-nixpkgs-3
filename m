From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.httpd: Improve virtualHosts and subservices.
Date: Tue, 24 Mar 2015 10:17:04 +0000
Message-ID: <6960.c85436116@nixpkgs.nixlore.dev>
In-Reply-To: <6960@nixpkgs.nixlore.dev>
References: <6960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6960#issuecomment-85436116
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra , `per-server-option.nix` is not a limitation, but it is in the way, and duplicating the documentation sounds like too much documentation.  I would prefer to alias the option declarations to the one define in the main config, such as the documentation is not duplicated, and the documentation reads  "Same as `services.httpd_v2.adminAddr`."
