From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug Fix Bonanza: Triage Vulnerabilities Since 16.03 (Vulnerability Roundup 1)
Date: Tue, 27 Sep 2016 21:26:12 +0000
Message-ID: <18856.c250003931@nixpkgs.nixlore.dev>
In-Reply-To: <18856@nixpkgs.nixlore.dev>
References: <18856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18856#issuecomment-250003931
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Home Stretch Update

@fpletz will try (but if anyone would like to chip in, that would be very helpful):
- [x] pidgin
- [x] dhcp
- [ ] samba

I will upgrade:
- [x] rpm to unstable: http://www.rpm.org/releases/testing/rpm-4.13.0-rc1.tar.bz2 (fedora did the same)
- [x] moin
- [x] tomcat and remove old tomcats from 16.09

We are worried about (and may need to mark as broken -- ping maintainers?):
- [x] openstack-neutron
- [x] mesos
- [x] opera (our packaged version is very old!)

mark as broken:
- [ ] java7 in 16.09 (remove in master)
- [x] redmine
- [x] asterisk
- [x] cryptopp
- [x] moodle
