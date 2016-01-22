From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: Use absolute shared library paths
Date: Fri, 22 Jan 2016 22:14:50 +0000
Message-ID: <12558.c174070070@nixpkgs.nixlore.dev>
In-Reply-To: <12558@nixpkgs.nixlore.dev>
References: <12558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12558#issuecomment-174070070
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig I'd like to understand the use case. Most of GI packages already work fine because the GIR has an absolute file with that patch. Would you elaborate on your case and why it doesn't work exactly?
