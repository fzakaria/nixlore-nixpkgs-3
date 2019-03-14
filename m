From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container interface is not removed when declarative container is removed.
Date: Thu, 14 Mar 2019 10:34:33 +0000
Message-ID: <16330.c472794347@nixpkgs.nixlore.dev>
In-Reply-To: <16330@nixpkgs.nixlore.dev>
References: <16330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16330#issuecomment-472794347
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if the bug is still present, I've failed to reproduce it locally on 18.09 and using a VM (through `makeTest`) on both 18.09 (37694c8cc0e9ecab60d06f1d9a2fd0073bcc5fa3) and 19.03 (9055b33db045c55ccd669baeef9a2e98eeadeca7). For some reason, the VM test does not boot on 1e1472ed93e1256dfdac4908ae8edcb90ceff21c.
