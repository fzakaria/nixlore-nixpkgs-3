From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative containers run as one-shot always restart despite positive exit status
Date: Sat, 15 Feb 2020 13:50:40 +0000
Message-ID: <73114.c586592094@nixpkgs.nixlore.dev>
In-Reply-To: <73114@nixpkgs.nixlore.dev>
References: <73114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73114#issuecomment-586592094
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite, we still need #76479 to stop containers restarting despite the positive service result.
