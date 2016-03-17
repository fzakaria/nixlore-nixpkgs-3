From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcollectdclient: init at 5.5.0
Date: Thu, 17 Mar 2016 11:46:00 +0000
Message-ID: <13981.c197842555@nixpkgs.nixlore.dev>
In-Reply-To: <13981@nixpkgs.nixlore.dev>
References: <13981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13981#issuecomment-197842555
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin @sheenobu As this library is built from the collectd sources, shouldn't we rather use another output in collectd itself or at least use the src from collectd because otherwise this library won't get updates when collectd is bumped?
