From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to run singularity as non-root user because of the privilege to operate /dev/loop*
Date: Mon, 05 Nov 2018 02:31:37 +0000
Message-ID: <49683.c435737341@nixpkgs.nixlore.dev>
In-Reply-To: <49683@nixpkgs.nixlore.dev>
References: <49683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49683#issuecomment-435737341
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah good point, it isn't a full solution, we would need to patch the paths too. This could all be handled by the singularity configuration option.
