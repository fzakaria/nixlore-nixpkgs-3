From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gImageReaderdon't recognize training files
Date: Wed, 23 Oct 2019 12:05:41 +0000
Message-ID: <71806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71806
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
gImageReader don't list the languages available,even when using user paths

**To Reproduce**
Steps to reproduce the behavior:
1. Install gImageReader
2. Run gImageReader
3. No language is detected

**Expected behavior**
gImageReader lists the available languages

**Screenshots**
![20191023_140103](https://user-images.githubusercontent.com/6931743/67390786-d5a38200-f58c-11e9-8cd4-1294d2c7e7b0.png)
```
ls /nix/store/2gi2x3v5nny2j3c7gshsn8lj9iypzkjm-tesseract-3.05.00/share/tessdata/
afr.traineddata@       kaz.traineddata@
amh.traineddata@       khm.traineddata@
ara.traineddata@       kir.traineddata@
asm.traineddata@       kor.traineddata@
aze_cyrl.traineddata@  kur.traineddata@
aze.traineddata@       lao.traineddata@
bel.traineddata@       lat.traineddata@
ben.traineddata@       lav.traineddata@
bod.traineddata@       lit.traineddata@
bos.traineddata@       mal.traineddata@
bul.traineddata@       mar.traineddata@
cat.traineddata@       mkd.traineddata@
ceb.traineddata@       mlt.traineddata@
ces.traineddata@       msa.traineddata@
chi_sim.traineddata@   mya.traineddata@
chi_tra.traineddata@   nep.traineddata@
chr.traineddata@       nld.traineddata@
configs/               nor.traineddata@
cym.traineddata@       ori.traineddata@
dan_frak.traineddata@  osd.traineddata@
dan.traineddata@       pan.traineddata@
deu_frak.traineddata@  pdf.ttf@
deu.traineddata@       pol.traineddata@
dzo.traineddata@       por.traineddata@
ell.traineddata@       pus.traineddata@
eng.traineddata@       ron.traineddata@
enm.traineddata@       rus.traineddata@
epo.traineddata@       san.traineddata@
equ.traineddata@       sin.traineddata@
est.traineddata@       slk_frak.traineddata@
eus.traineddata@       slk.traineddata@
fas.traineddata@       slv.traineddata@
fin.traineddata@       spa_old.traineddata@
fra.traineddata@       spa.traineddata@
frk.traineddata@       sqi.traineddata@
frm.traineddata@       srp_latn.traineddata@
gle.traineddata@       srp.traineddata@
glg.traineddata@       swa.traineddata@
grc.traineddata@       swe.traineddata@
guj.traineddata@       syr.traineddata@
hat.traineddata@       tam.traineddata@
heb.traineddata@       tel.traineddata@
hin.traineddata@       tessconfigs/
hrv.traineddata@       tgk.traineddata@
hun.traineddata@       tgl.traineddata@
iku.traineddata@       tha.traineddata@
ind.traineddata@       tir.traineddata@
isl.traineddata@       tur.traineddata@
ita_old.traineddata@   uig.traineddata@
ita.traineddata@       ukr.traineddata@
jav.traineddata@       urd.traineddata@
jpn.traineddata@       uzb_cyrl.traineddata@
kan.traineddata@       uzb.traineddata@
kat_old.traineddata@   vie.traineddata@
kat.traineddata@       yid.traineddata@

```

**Additional context**
Add any other context about the problem here.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.20, NixOS, 20.03pre197685.f35f0880f2c (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20190922_382aa05`
 - channels(root): `"nixos-20.03pre197685.f35f0880f2c"`
 - channels(paki): `"nixos-20.03pre196201.07d4df59626"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
   - gImageReader
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71806
