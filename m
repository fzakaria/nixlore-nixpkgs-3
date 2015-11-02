From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add services.jenkins.jobBuilder option
Date: Mon, 02 Nov 2015 14:04:43 +0000
Message-ID: <10551.c153024831@nixpkgs.nixlore.dev>
In-Reply-To: <10551@nixpkgs.nixlore.dev>
References: <10551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10551#issuecomment-153024831
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: I thought about removing the .enable option, and automatically enabling if any jobs are defined. But since there are three different entry points for defining jobs (yamlJobs, jsonJobs and nixJobs), I think it's better to have the .enable option. That way one can more easily force the option off.
