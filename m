From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [RFC] Add lifecycle stages to nixpkgs
Date: Tue, 24 Jan 2017 14:37:29 +0000
Message-ID: <22096.c274820300@nixpkgs.nixlore.dev>
In-Reply-To: <22096@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096#issuecomment-274820300
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could block evaluation by default but have it allowed with setting some option `iKnowIAmRunningOldVersion = "16.09";` or something.
