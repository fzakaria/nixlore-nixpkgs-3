From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: su does not retain `XDG_RUNTIME_DIR`
Date: Mon, 22 Jan 2018 14:37:15 +0000
Message-ID: <34042.c359441372@nixpkgs.nixlore.dev>
In-Reply-To: <34042@nixpkgs.nixlore.dev>
References: <34042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34042#issuecomment-359441372
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running as root can sometimes help test whether there is a permissions problem. If running as root is not a supported operation, then I would much rather just see an error message, instead of a degraded experience, but a Plasma developer should probably also have a say in this. If the option is degraded experience or a message like "Running as root is not supported", then I would prefer such a message.
