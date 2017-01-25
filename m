From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq package questions
Date: Wed, 25 Jan 2017 07:15:53 +0000
Message-ID: <14829.c275036171@nixpkgs.nixlore.dev>
In-Reply-To: <14829@nixpkgs.nixlore.dev>
References: <14829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14829#issuecomment-275036171
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your investigation, John! The fix seems rather simple: just add `findlib` to the build inputs. Let me merge #21879 and I’ll do it.
